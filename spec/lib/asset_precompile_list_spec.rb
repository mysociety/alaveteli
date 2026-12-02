require 'spec_helper'

RSpec.describe AssetPrecompileList do
  subject { described_class.new(paths, entries, root: root).to_a }

  let(:root) { Pathname.new(Dir.mktmpdir) }
  let(:paths) { [root.join('theme/images'), root.join('app/images')] }
  let(:entries) { ['manifest.js'] }

  def write(path, name)
    file = root.join(path, name)
    file.dirname.mkpath
    file.write('')
  end

  after { root.rmtree }

  describe '#to_a' do
    it 'keeps entries which are already logical paths' do
      is_expected.to include('manifest.js')
    end

    it 'drops Procs, which Sprockets 4 cannot resolve' do
      entries << ->(_logical_path, _filename) { true }
      is_expected.to eq(['manifest.js'])
    end

    it 'lists loose assets as logical paths' do
      write('app/images', 'logo.png')
      is_expected.to include('logo.png')
    end

    it 'lists a shadowed asset once so Sprockets picks the winner' do
      write('app/images', 'search.png')
      write('theme/images', 'search.png')
      expect(subject.count('search.png')).to eq(1)
    end

    it 'ignores assets outside the application' do
      outside = Pathname.new(Dir.mktmpdir)
      (outside + 'gem.png').write('')
      paths << outside
      is_expected.not_to include('gem.png')
    end

    it 'ignores sources the manifest already lists' do
      %w[main.scss main.css main.js].each { |name| write('app/images', name) }
      is_expected.to eq(['manifest.js'])
    end

    it 'ignores files without an extension' do
      write('app/images', '.keep')
      is_expected.to eq(['manifest.js'])
    end

    it 'names an ERB template after the file it compiles to' do
      write('app/images', 'manifest.json.erb')
      is_expected.to include('manifest.json')
    end

    it 'keeps the path relative to the asset directory' do
      write('app/images', 'status/sprite.png')
      is_expected.to include('status/sprite.png')
    end
  end
end
