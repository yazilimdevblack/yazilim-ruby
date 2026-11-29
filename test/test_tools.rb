# frozen_string_literal: true
require "minitest/autorun"
require_relative "../applications/smart_file_manager"

class YazilimRubyToolsTest < Minitest::Test
  def test_known_extensions
    assert_equal "Images", category_for("photo.PNG")
    assert_equal "Documents", category_for("notes.pdf")
  end

  def test_unknown_extension
    assert_equal "Other", category_for("data.unknownext")
  end
end
