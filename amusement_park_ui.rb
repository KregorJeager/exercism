require_relative 'amusement_park'
class Park_ui
  def initialize
    @attendees = []
  end
  
  def ui_start
    loop do
      input = operator_input
      case input
      when 'add_attendee'
        add_attendee 
      when 'list_attendee'
        list_attendee       
      end
    end
  end

  def list_attendee
    puts "NAME      Height Pass"
    @attendees.each do |attendee|
      printf "%-10s%-6d %s\n", attendee.name, attendee.height, attendee.pass_id
    end
  end
  def add_attendee
    height = get_number_input('height')
    name = get_string_input('name')
    @attendees << Attendee.new(name, height)
  end

  def get_string_input(type)
    loop do
      print "Enter #{type}:"
      input = gets.chomp
      return input unless is_number?(input)
      puts "#{input} is not a string"
    end
  end

  def get_number_input(type)
    loop do
      print "Enter #{type}:"
      input = gets.chomp
      return input.to_i if is_number?(input)
      puts "#{input} is not a number"
    end
  end

  def is_number?(string)
    num = string.to_i
    string == num.to_s
  end

  def operator_input
    print '$=> '
    gets.chomp
  end
end

park = Park_ui.new

park.ui_start
