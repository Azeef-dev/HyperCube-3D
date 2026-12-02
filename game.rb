require 'gosu'

class Star
  attr_reader :x, :y, :z

  def initialize
    reset
    @z = rand(1..800)
  end

  def reset
    @x = rand(-400..400)
    @y = rand(-300..300)
    @z = 800
  end

  def update(speed)
    @z -= speed
    reset if @z <= 0
  end
end

class CubeObstacle
  attr_reader :x, :y, :z, :size

  def initialize
    reset
  end

  def reset
    @x = rand(-350..350)
    @y = rand(-250..250)
    @z = 1000
    @size = 80
  end

  def update(speed)
    @z -= speed
  end

  def off_screen?
    @z <= 10
  end
end

class HyperCubeGame < Gosu::Window
  def initialize
    super 800, 600, false
    self.caption = "HyperCube 3D - Space Runner"

    @player_x = 0
    @player_y = 150
    @speed = 12
    @score = 0
    @game_over = false

    @font = Gosu::Font.new(25)
    @big_font = Gosu::Font.new(50)

    # 3D Stars background
    @stars = Array.new(150) { Star.new }
    @obstacles = [CubeObstacle.new]
  end

  def update
    if @game_over
      if Gosu.button_down?(Gosu::KB_R)
        restart_game
      end
      return
    end

    # Controls (Arrow Keys ya WASD)
    @player_x -= 8 if Gosu.button_down?(Gosu::KB_LEFT) || Gosu.button_down?(Gosu::KB_A)
    @player_x += 8 if Gosu.button_down?(Gosu::KB_RIGHT) || Gosu.button_down?(Gosu::KB_D)
    @player_y -= 8 if Gosu.button_down?(Gosu::KB_UP) || Gosu.button_down?(Gosu::KB_W)
    @player_y += 8 if Gosu.button_down?(Gosu::KB_DOWN) || Gosu.button_down?(Gosu::KB_S)

    # Screen boundary limits
    @player_x = [[@player_x, -350].max, 350].min
    @player_y = [[@player_y, -250].max, 250].min

    # Update Stars (3D Space effect)
    @stars.each { |star| star.update(@speed) }

    # Speed aur Score increase
    @score += 1
    @speed += 0.002

    # Add more obstacles over time
    if @obstacles.size < 4 && rand < 0.02
      @obstacles << CubeObstacle.new
    end

    # Update Obstacles & Check Collisions
    @obstacles.each do |cube|
      cube.update(@speed)

      # 3D Collision Detection (Jab cube kareeb aa jaye)
      if cube.z.between?(20, 100)
        dist_x = (@player_x - cube.x).abs
        dist_y = (@player_y - cube.y).abs
        if dist_x < 50 && dist_y < 50
          @game_over = true
        end
      end

      cube.reset if cube.off_screen?
    end
  end

  def draw
    # Center points
    cx = width / 2
    cy = height / 2

    # 1. Draw 3D Stars (Depth projection)
    @stars.each do |s|
      k = 250.0 / s.z
      px = cx + s.x * k
      py = cy + s.y * k
      size = [4 * k, 1].max
      draw_rect(px, py, size, size, Gosu::Color::WHITE) if px.between?(0, width) && py.between?(0, height)
    end

    # 2. Draw 3D Incoming Cubes (Perspective projection)
    @obstacles.each do |c|
      next if c.z <= 10
      k = 300.0 / c.z
      px = cx + c.x * k
      py = cy + c.y * k
      size = c.size * k

      # Front face (Red 3D Box)
      draw_rect(px - size/2, py - size/2, size, size, Gosu::Color.argb(220, 255, 60, 60))
      # Border effect
      draw_line(px - size/2, py - size/2, Gosu::Color::YELLOW, px + size/2, py - size/2, Gosu::Color::YELLOW)
      draw_line(px - size/2, py + size/2, Gosu::Color::YELLOW, px + size/2, py + size/2, Gosu::Color::YELLOW)
    end

    # 3. Draw Player (Spaceship)
    draw_player(cx + @player_x, cy + @player_y)

    # 4. Draw UI / Score
    @font.draw_text("Score: #{@score}", 20, 20, 1, 1.0, 1.0, Gosu::Color::GREEN)
    @font.draw_text("Speed: #{@speed.to_i}", 20, 50, 1, 1.0, 1.0, Gosu::Color::CYAN)

    if @game_over
      @big_font.draw_text("GAME OVER!", 250, 240, 2, 1.0, 1.0, Gosu::Color::RED)
      @font.draw_text("Press 'R' to Restart", 310, 310, 2, 1.0, 1.0, Gosu::Color::WHITE)
    end
  end

  def draw_player(x, y)
    # Futuristic Spaceship Shape
    Gosu.draw_triangle(
      x, y - 25, Gosu::Color::CYAN,          # Nose
      x - 25, y + 20, Gosu::Color::BLUE,     # Left Wing
      x + 25, y + 20, Gosu::Color::BLUE,     # Right Wing
      1
    )
    # Jet Engine Flame
    Gosu.draw_triangle(
      x - 10, y + 20, Gosu::Color::YELLOW,
      x + 10, y + 20, Gosu::Color::YELLOW,
      x, y + 35, Gosu::Color::RED,
      1
    )
  end

  def restart_game
    @player_x = 0
    @player_y = 150
    @speed = 12
    @score = 0
    @game_over = false
    @obstacles = [CubeObstacle.new]
  end
end

HyperCubeGame.new.show