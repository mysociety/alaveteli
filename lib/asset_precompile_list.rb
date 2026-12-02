##
# Lists the assets Sprockets should precompile, as logical paths.
#
# Sprockets 4 dropped Proc support in `config.assets.precompile`, and it
# refuses to link two files that resolve to the same output path. Themes rely
# on both: they register a Proc for their own loose assets, and they override
# core images by shadowing the filename on a higher priority asset path.
#
# Listing loose assets as logical paths avoids both. Sprockets resolves a
# logical path to a single file using the load path order themes already
# depend on, so the theme's copy wins and the core one is left out.
#
# Only paths inside the application are walked. Gems list their own assets.
#
class AssetPrecompileList
  # Extensions Sprockets compiles into JavaScript or CSS. Those are listed by
  # the manifest, so everything else in an asset directory is what we want.
  COMPILED_EXTENSIONS = %w[.js .css .scss .sass].freeze

  def initialize(paths, entries, root: Rails.root)
    @paths = paths
    @entries = entries
    @root = Pathname.new(root)
  end

  def to_a
    declared + loose
  end

  private

  attr_reader :paths, :entries, :root

  def declared
    entries.flatten.reject { |entry| entry.respond_to?(:call) }
  end

  def loose
    local_paths.flat_map { |path| logical_paths(path) }.uniq
  end

  def local_paths
    paths.map { |path| Pathname.new(path) }.select do |path|
      path.directory? && path.to_s.start_with?("#{root}/")
    end
  end

  def logical_paths(path)
    path.glob('**/*').select(&:file?).
      map { |file| logical_path(file.relative_path_from(path)) }.
      compact
  end

  # Sprockets serves `foo.json.erb` as `foo.json`, so drop the template
  # extension before deciding whether to keep the asset.
  def logical_path(relative)
    name = relative.to_s.delete_suffix('.erb')
    extension = File.extname(name)
    return if extension.empty? || COMPILED_EXTENSIONS.include?(extension)

    name
  end
end
