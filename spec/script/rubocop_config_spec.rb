require 'spec_helper'
require 'open3'

RSpec.describe 'script/rubocop-config autocorrect' do
  let(:script) { Rails.root.join('script/rubocop-config').to_s }

  let(:config) do
    <<~YAML
      AllCops:
        TargetRubyVersion: 3.4
        DisabledByDefault: true
        SuggestExtensions: false

      Style/StringLiterals:
        Enabled: false

      Layout/SpaceAroundOperators:
        Enabled: false
    YAML
  end

  let(:code) do
    <<~RUBY
      # frozen_string_literal: true

      A = "a"
      B = "b"
      C = 1+2
    RUBY
  end

  around do |example|
    Dir.mktmpdir do |dir|
      @dir = dir
      File.write(File.join(dir, '.rubocop.yml'), config)
      File.write(File.join(dir, 'code.rb'), code)
      example.call
    end
  end

  def run_script(*args)
    out, err, status = Open3.capture3(script, 'autocorrect', *args, chdir: @dir)
    expect(status).to be_success, err
    out
  end

  def read(file)
    File.read(File.join(@dir, file))
  end

  it 'corrects and enables the cop with the most correctable offenses' do
    expect(run_script).to eq("cop=Style/StringLiterals\noffenses=2\n")
    expect(read('code.rb')).to include("A = 'a'\nB = 'b'\nC = 1+2")
    expect(read('.rubocop.yml')).
      to include("Style/StringLiterals:\n  Enabled: true")
  end

  it 'does not pick a skipped cop' do
    expect(run_script('--skip', 'Style/StringLiterals')).
      to eq("cop=Layout/SpaceAroundOperators\noffenses=1\n")
    expect(read('code.rb')).to include("A = \"a\"\nB = \"b\"\nC = 1 + 2")
  end

  context 'when no cop has offenses to correct' do
    let(:code) { "# frozen_string_literal: true\n\nA = 1\n" }

    it 'prints nothing and changes nothing' do
      expect(run_script).to eq('')
      expect(read('code.rb')).to eq(code)
      expect(read('.rubocop.yml')).to eq(config)
    end
  end
end
