module GemUtil
  extend self

  # 在项目根目录执行，把 engine/*/*.gemspec 同步到 vendor/package/
  def copy
    Dir['engine/*/*.gemspec'].each do |file|
      dir = File.dirname(file)
      dest = File.join('vendor/package', File.basename(dir))
      FileUtils.mkdir_p(dest)
      FileUtils.cp(file, dest)

      File.read(file).scan(/require_relative\s+["'](.+)["']/) do |rel,|
        to = File.join(dest, "#{rel}.rb")
        FileUtils.mkdir_p(File.dirname(to))
        FileUtils.cp(File.join(dir, "#{rel}.rb"), to)
      end
    end
  end

end
