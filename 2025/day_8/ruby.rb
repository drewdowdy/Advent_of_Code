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
