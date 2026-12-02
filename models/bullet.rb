class Bullet
  attr_reader :x, :y, :dead

  def initialize(x, y)
    @x = x
    @y = y
    @vy = -14
    @dead = false
  end

  def update
    @y += @vy
    @dead = true if @y < 0
  end

  def draw
    # Neon Cyan Laser with Glow
    Gosu.draw_rect(@x - 2, @y, 4, 16, Gosu::Color::CYAN, 2)
    Gosu.draw_rect(@x - 4, @y + 2, 8, 12, Gosu::Color.argb(100, 0, 255, 255), 1)
  end
end