class Enemy
  attr_reader :x, :y, :hp, :dead, :points, :color

  def initialize(type = :scout)
    @type = type
    @x = rand(50..750)
    @y = -30
    @dead = false

    if @type == :cruiser
      @hp = 4
      @speed = 2.5
      @points = 50
      @color = Gosu::Color::FUCHSIA
    else
      @hp = 1
      @speed = 4.5
      @points = 20
      @color = Gosu::Color::RED
    end
  end

  def hit!
    @hp -= 1
    @dead = true if @hp <= 0
  end

  def update
    @y += @speed
    @dead = true if @y > 620
  end

  def draw
    if @type == :cruiser
      Gosu.draw_triangle(@x, @y + 20, @color, @x - 20, @y - 15, @color, @x + 20, @y - 15, @color, 2)
    else
      Gosu.draw_triangle(@x, @y + 15, @color, @x - 12, @y - 12, @color, @x + 12, @y - 12, @color, 2)
    end
  end
end