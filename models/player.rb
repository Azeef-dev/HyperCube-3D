class Player
  attr_reader :x, :y, :health, :shield, :max_health, :max_shield

  def initialize
    @x = 400
    @y = 520
    @speed = 7
    @max_health = 100
    @health = 100
    @max_shield = 100
    @shield = 100
    @cooldown = 0
  end

  def damage!(amount)
    if @shield > 0
      @shield -= amount
      if @shield < 0
        @health += @shield
        @shield = 0
      end
    else
      @health -= amount
    end
    @health = 0 if @health < 0
  end

  def regen_shield
    @shield = [@shield + 0.1, @max_shield].min
  end

  def update(particles)
    regen_shield
    @cooldown -= 1 if @cooldown > 0

    # Engine thruster particles
    if rand < 0.6
      particles << Particle.new(@x - 8, @y + 15, Gosu::Color::YELLOW)
      particles << Particle.new(@x + 8, @y + 15, Gosu::Color::CYAN)
    end
  end

  def move_left;  @x = [@x - @speed, 30].max; end
  def move_right; @x = [@x + @speed, 770].min; end
  def move_up;    @y = [@y - @speed, 50].max; end
  def move_down;  @y = [@y + @speed, 550].min; end

  def shoot(bullets)
    return unless @cooldown <= 0
    bullets << Bullet.new(@x - 12, @y - 10)
    bullets << Bullet.new(@x + 12, @y - 10)
    @cooldown = 12 # Weapon fire rate
  end

  def draw
    # Advanced Cyberpunk Interceptor Winged Ship
    Gosu.draw_triangle(@x, @y - 25, Gosu::Color::WHITE, @x - 22, @y + 15, Gosu::Color::AQUA, @x + 22, @y + 15, Gosu::Color::AQUA, 2)
    Gosu.draw_triangle(@x, @y - 10, Gosu::Color::BLUE, @x - 8, @y + 18, Gosu::Color::BLUE, @x + 8, @y + 18, Gosu::Color::BLUE, 3)

    # Shield Bubble Glow (Only visible if shield active)
    if @shield > 10
      alpha = (@shield / 100.0 * 60).to_i
      Gosu.draw_rect(@x - 30, @y - 30, 60, 60, Gosu::Color.argb(alpha, 0, 180, 255), 1)
    end
  end
end