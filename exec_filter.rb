require 'json'

count = 0
while line = STDIN.gets
  msg = JSON.parse(line)
  msg['count'] = count
  msg['timestamp'] = Time.now
  msg['execfiltertemp'] = "filtered.test"

  STDOUT.puts msg.to_json
  STDOUT.flush
  STDOUT.sync
  count += 1
end
