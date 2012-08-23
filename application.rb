#!/usr/bin/env ruby
# encoding: UTF-8
$LOAD_PATH.unshift "#{File.dirname(__FILE__)}/lib"
require "bundler/setup"
Bundler.require
require "pp"

set :haml, escape_html: true

get "/" do
  haml :index
end

get "/:text" do
  @text = params[:text]
  @codepoints = @text.codepoints.map{|i|
    c = UnicodeUtils::Codepoint.new(i)
    info = { char: c.to_s,
      ord: c.ord,
      name: c.name,
      uplus: c.uplus
    }
    info[:unihan] = unihan_url(c) if c.name =~ /^CJK UNIFIED IDEOGRAPH/
    info
  }
  haml :index
end

def unihan_url(codepoint)
  "http://www.unicode.org/cgi-bin/GetUnihanData.pl?codepoint=#{codepoint.ord.to_s(16)}"
end
