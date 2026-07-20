require 'json'

class DuplicateCheckingHash < Hash
  attr_reader :duplicate_keys

  def initialize
    super
    @duplicate_keys = []
  end

  def []=(key, value)
    @duplicate_keys << key if key?(key)
    super
  end
end

abort "Usage: #{$PROGRAM_NAME} <json-file>..." if ARGV.empty?

duplicates_found = false
ARGV.each do |file_path|
  document = JSON.parse(File.read(file_path), object_class: DuplicateCheckingHash)
  document.duplicate_keys.uniq.each do |key|
    warn "The top-level key '#{key}' appears more than once in '#{file_path}'!"
    duplicates_found = true
  end
end

exit 1 if duplicates_found
