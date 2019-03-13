#!/usr/bin/env ruby
# encoding: UTF-8
$LOAD_PATH.unshift "#{File.dirname(__FILE__)}/lib"
require "bundler/setup"
Bundler.require
require "pp"

set :haml, escape_html: true

def uplus(codepoint)
  "U+" + ("%X" % codepoint).rjust(4, "0")
end

get "/" do
  haml :index
end

get "/:text" do
  @text = params[:text]
  @codepoints = @text.codepoints.map{|codepoint|
    char = codepoint.chr(Encoding::UTF_8)
    info = {
      char: char,
      ord: codepoint,
      name: Unicode::Name.of(char),
      uplus: uplus(codepoint)
    }
    info[:unihan] = unihan_url(codepoint) if info[:name] =~ /^CJK UNIFIED IDEOGRAPH/
    info
  }
  haml :index
end

def unihan_url(codepoint)
  "http://www.unicode.org/cgi-bin/GetUnihanData.pl?codepoint=#{codepoint.to_s(16)}"
end
