module GemUtil
  extend self

  # 在项目根目录执行，把 engine/**/*.gemspec 及其引用的文件同步到 vendor/package/
  def copy
    Dir['engine/**/*.gemspec'].reject { |f| f.include?('/test/') }.each do |file|
      dest = file.sub('engine/', 'vendor/package/')
      FileUtils.mkdir_p(File.dirname(dest))
      FileUtils.cp(file, dest)

      File.read(file).scan(/(?:require_relative\s+|File\.expand_path\()["'](.+?)["']/) do |rel,|
        src = [rel, "#{rel}.rb"].map { |p| File.expand_path(p, File.dirname(file)) }.find { |p| File.file?(p) }
        next unless src
        to = src.sub("#{Dir.pwd}/engine/", 'vendor/package/')
        FileUtils.mkdir_p(File.dirname(to))
        FileUtils.cp(src, to)
      end
    end
  end

end
