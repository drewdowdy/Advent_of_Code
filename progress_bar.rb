# class ProgressBar
#   def initialize(total, current=0, progress_mark='=')
#     @total = total.to_f
#     @current = current.to_f
#     @progress_mark = progress_mark
#     @terminal_width = `tput cols`.to_i
#     @bar_width = @terminal_width - 10
#     @start = Time.now
#     @completed = false
#   end

#   def increment
#     return if @completed

#     @current += 1
    
#     if @current >= @total
#       @current = @total
#       @completed = true
#     end
    
#     render  
#   end

#   private

#   def render
#     print "\r\e[2K"

#     percentage = (@current / @total) * 100
#     complete_num = ((percentage / 100) * @bar_width).round

#     completed = @progress_mark * complete_num
#     remaining = ' ' * (@bar_width - complete_num)

#     print "[#{completed}#{remaining}]#{percentage.round(1)}%"
#     print "\r\e[K"
#     print "#{@current} / #{@total}"

#     print "\e[1A" unless @completed
    
#     print "\nCompleted in #{Time.now - @start}\n" if @completed
#   end
# end

class ProgressBar
  DEFAULT_WIDTH = 80
  
  def initialize(total, current: 0, progress_mark: '=', width: nil)
    @total = total.to_f
    @current = current.to_f
    @progress_mark = progress_mark
    @bar_width = (width || calculate_bar_width) - 10  # Reserve space for percentage
    @start_time = Time.now
    @completed = false
    @last_output_length = 0
  end

  def increment(amount = 1)
    return if @completed
    
    @current += amount
    @completed = @current >= @total
    @current = @total if @completed
    
    render
  end
  
  def set(value)
    @current = value.clamp(0, @total)
    @completed = @current >= @total
    render
  end

  def finish
    @current = @total
    @completed = true
    render
  end

  private

  def calculate_bar_width
    terminal_width = if STDOUT.tty?
      `tput cols`.to_i rescue DEFAULT_WIDTH
    else
      DEFAULT_WIDTH
    end
    
    [terminal_width, 40].max  # Ensure minimum width
  end

  def render
    percentage = (@current / @total) * 100
    complete_width = ((percentage / 100) * @bar_width).round
    
    completed = @progress_mark * complete_width
    remaining = ' ' * (@bar_width - complete_width)
    
    bar = "[#{completed}#{remaining}] #{percentage.round(1)}%"
    counter = "#{@current.to_i}/#{@total.to_i}"
    
    # Clear previous output and move up two rows
    print "\r\e[1A"
    # if @last_output_length > 0
    
    # Build output
    output = "#{bar}\n#{counter}"
    @last_output_length = output.length
    
    print output
    
    if @completed
      elapsed = Time.now - @start_time
      puts " - Completed in #{format_time(elapsed)}"
    else
      STDOUT.flush
    end
  end
  
  def format_time(seconds)
    if seconds < 60
      "#{seconds.round(2)}s"
    elsif seconds < 3600
      "#{(seconds / 60).round(2)}m"
    else
      "#{(seconds / 3600).round(2)}h"
    end
  end
end

# # Basic usage
# bar = ProgressBar.new(100)
# 100.times do
#   sleep(0.1)
#   bar.increment
# end

# # With custom increment
# bar = ProgressBar.new(1000)
# 10.times do
#   bar.increment(100)
#   sleep(0.5)
# end

# # Set arbitrary value
# bar = ProgressBar.new(500)
# bar.set(250)
