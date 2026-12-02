class Particle
  attr_reader :dead

  def initialize(x, y, color)
    @x = x
    @y = y
    @color = color
    @vx = rand(-4.0..4.0)
    @vy = rand(-4.0..4.0)
    @life = 255
    @dead = false
  end

  def update
    @x += @vx
    @y += @vy
    @life -= 10
    @dead = true if @life <= 0
  end

  def draw
    c = Gosu::Color.argb(@life, @color.red, @color.green, @color.blue)
    Gosu.draw_rect(@x - 2, @y - 2, 4, 4, c, 1)
  end
end