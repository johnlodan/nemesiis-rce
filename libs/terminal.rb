
require "tty-reader"
require "tty-screen"

def terminal(commands)
  reader = TTY::Reader.new
  query = ""
  index = 0
  matches = []

  green = "\e[32m"
  gray  = "\e[90m"
  cyan  = "\e[36m"
  reset = "\e[0m"

  prefix = "shell#: "

  # Handle arrow keys only once
  reader.on(:keydown) do
    unless matches.empty?
      index = [index + 1, matches.length - 1].min
    end
  end

  reader.on(:keyup) do
    unless matches.empty?
      index = [index - 1, 0].max
    end
  end

  loop do
    # Search alias, command, and value
    matches = if query.empty?
      []
    else
      commands.lazy.select do |cmd|
        [:alias, :command, :value].any? do |key|
          cmd[key].to_s.downcase.include?(query.downcase)
        end
      end.first(5)
    end

    # Keep selection within valid range
    if matches.empty?
      index = 0
    else
      index = [index, matches.length - 1].min
    end

    width = [TTY::Screen.width.to_i - 2, 20].max
    lines = []

    unless matches.empty?
      lines << "#{gray}  COMMAND SUGGESTIONS#{reset}"

      matches.each_with_index do |cmd, i|
        marker = i == index ? ">" : " "
        name = cmd[:alias].to_s[0, 16].ljust(16)
        desc = cmd[:description].to_s

        line = "  #{marker} #{name} #{desc}"
        line = line[0, width]

        lines << (
          i == index ? "#{green}#{line}#{reset}" : line
        )
      end

      lines << ""

      selected_command = matches[index][:command].to_s
      detail = "  #{selected_command}"[0, width]

      lines << "#{cyan}#{detail}#{reset}"
      lines << "#{gray}  ↑↓ Navigate | Tab Complete | Enter Select#{reset}"
    end

    # Clear previous suggestions and redraw
    print "\r\e[J#{green}#{prefix}#{reset}#{query}"

    lines.each do |line|
      print "\n#{line}"
    end

    # Restore cursor to input line
    unless lines.empty?
      print "\e[#{lines.length}A"
    end

    print "\r\e[#{prefix.length + query.length}C"
    $stdout.flush

    key = reader.read_keypress

    case key
    when "\t"
      unless matches.empty?
        query = matches[index][:alias].to_s
        index = 0
      end

    when "\r", "\n"
      input = matches.empty? ? query : matches[index][:alias]

      print "\r\e[J#{green}#{prefix}#{reset}#{input}\n"
      return input

    when "\u007F", "\b", "\u0008"
      query = query[0...-1]
      index = 0

    when "\e", "\u0003"
      print "\r\e[J\n"
      return nil

    else
      # Only add printable characters
      if key&.match?(/\A[[:print:]]\z/)
        query += key
        index = 0
      end
    end
  end
end
