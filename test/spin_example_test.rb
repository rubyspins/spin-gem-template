# frozen_string_literal: true

require "spin_example"

puts "version=#{SpinExample::VERSION}"
puts "init_count=#{SpinExample.init_count}"
puts "ascii=#{SpinExample.label("ruby")}"
puts "trimmed=#{SpinExample.label("  spinel  ")}"
puts "unicode=#{SpinExample.label("ルビー ruby")}"
puts "tags=#{SpinExample.join_tags(["ruby", "", "  ", "ルビー", nil, "native"])}"
puts "empty_tags=#{SpinExample.join_tags([])}"

begin
  SpinExample.label("   ")
  puts "blank_error=missed"
rescue ArgumentError => e
  puts "blank_error=#{e.message}"
end

begin
  SpinExample.label(nil)
  puts "nil_error=missed"
rescue ArgumentError => e
  puts "nil_error=#{e.message}"
end
