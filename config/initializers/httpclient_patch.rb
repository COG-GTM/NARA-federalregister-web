begin
  require 'httpclient'
rescue LoadError
  # openid_connect >= 2.0 uses Faraday instead of httpclient
end

if defined?(HTTPClient)
  class HTTPClient
    alias original_initialize initialize

    def initialize(*args, &block)
      original_initialize(*args, &block)

      # Force use of the default system CA certs
      @session_manager&.ssl_config&.set_default_paths
    end
  end
end
