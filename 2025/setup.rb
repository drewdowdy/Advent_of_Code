require 'fileutils'

def make_directories
  (1..12).each do |n|
    FileUtils.mkdir("day_#{n}")
    puts "Created directory: day_#{n}"
  end
end

def make_files
  files = {
    'input.txt' => '',
    'ruby.rb' => <<~CONTENT
    =begin

    insert link of problem

    =end

    # Helper Methods
    def load_file_content(rel_path)
      full_path = File.join(__dir__, rel_path)
      content = File.read(full_path)
    end

    def parse(content)
      # define how to parse here
    end
    CONTENT
  }

  (1..12).each do |num|
    dir = "day_#{num}"

    files.each do |file, content|
      full_path = File.join(dir, file)
      
      File.write(full_path, content)
      puts "Created file: #{file} in #{full_path}"
    end
  end
end

# make_directories
# make_files
