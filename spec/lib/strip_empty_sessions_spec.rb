require 'spec_helper'

RSpec.describe StripEmptySessions do
  def make_response(session_data, response_headers)
    app = ->(env) do
      env['rack.session'] = session_data
      return [200, response_headers, ['content']]
    end

    app = StripEmptySessions.new(app, key: 'mykey', path: '', httponly: true)

    Rack::MockRequest.new(app).get('/', HTTP_ACCEPT: 'text/html', lint: true)
  end

  let(:application_response_headers) do
    { 'content-type' => 'text/html',
      'set-cookie' => 'mykey=f274c61a35320c52d45; path=/; HttpOnly'.freeze }
  end

  let(:no_set_cookie_header) do
    { 'content-type' => 'text/html' }
  end

  let(:several_set_cookie_headers) do
    { 'content-type' => 'text/html',
      'set-cookie' => ['mykey=f274c61a35320c52d45; path=/; HttpOnly',
                       'other=mydata'].freeze }
  end

  context 'there is meaningful data in the session' do
    let(:session_data) do
      { 'some_real_data' => 'important',
        'session_id' => 'my_session_id',
        '_csrf_token' => 'hi_there' }
    end

    it 'does not prevent a cookie being set' do
      response = make_response(session_data, application_response_headers)

      expect(response.headers['set-cookie']).
        to eq('mykey=f274c61a35320c52d45; path=/; HttpOnly')
    end
  end

  context 'there is no meaningful data in the session' do
    let(:session_data) do
      { 'session_id' => 'my_session_id',
        '_csrf_token' => 'hi_there' }
    end

    it 'does not strip any other header' do
      response = make_response(session_data, application_response_headers)
      expect(response.headers['content-type']).to eq('text/html')
    end

    it 'strips the session cookie setting header ' do
      response = make_response(session_data, application_response_headers)
      expect(response.headers).not_to have_key('set-cookie')
    end

    it 'strips the session cookie setting header even with a locale' do
      session_data['locale'] = 'en'
      response = make_response(session_data, application_response_headers)
      expect(response.headers).not_to have_key('set-cookie')
    end

    it 'strips the header if the session cookie is the only one in an array' do
      headers = { 'content-type' => 'text/html',
                  'set-cookie' => ['mykey=f274c61a35320c52d45; path=/'] }
      response = make_response(session_data, headers)
      expect(response.headers).not_to have_key('set-cookie')
    end

    it 'does not strip the session cookie setting for signed in users' do
      session_data['user_id'] = 1
      response = make_response(session_data, application_response_headers)

      expect(response.headers['set-cookie']).
        to eq('mykey=f274c61a35320c52d45; path=/; HttpOnly')
    end

    it 'strips only the session cookie setting header if there are several' do
      response = make_response(session_data, several_set_cookie_headers)
      expect(response.headers['set-cookie']).to eq(['other=mydata'])
    end

    it 'does not add a set-cookie header if the application does not set it' do
      response = make_response(session_data, no_set_cookie_header)
      expect(response.headers['set-cookie']).to eq(nil)
    end
  end
end
