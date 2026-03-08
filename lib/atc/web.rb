# frozen_string_literal: true

class Web
  APIS = {
    github: {
      url: 'api.github.com',
      endpoints: [
        '/foo',
        '/bar',
        '/baz'
      ]
    },
    jira: {
      url: 'api.jira.com',
      endpoints: [
        '/bing/',
        '/bang',
        '/bong'
      ]
    }
  }

  def self.api_list
    APIS
  end
end
