require 'gosu'
require_relative 'models/particle'
require_relative 'models/bullet'
require_relative 'models/enemy'
require_relative 'models/player'
require_relative 'ui/hud'

class NeonStrikeGame < Gosu::Window
  def initialize
    super 800, 600, false
    self.caption = "Neon Strike: Cyber Assault"

    @state = :menu # States: :menu, :playing, :game_over
    @hud = HUD.new
    @stars = Array.new(80) { { x: rand(800), y: rand(600), speed: rand(1..5) } }
    
    reset_game
  end

  def reset_game
    @player = Player.new
    @bullets = []
    @enemies = []
    @particles = []
    @score = 0
    @wave = 1
    @spawn_timer = 0
  end

  def update
    # Background Starfield movement
    @stars.each do |s|
      s[:y] += s[:speed]
      s[:y] = 0 if s[:y] > 600
    end

    case @state
    when :menu
      @state = :playing if Gosu.button_down?(Gosu::KB_SPACE)
    when :game_over
      if Gosu.button_down?(Gosu::KB_R)
        reset_game
        @state = :playing
      end
    when :playing
      update_gameplay
    end
  end

  def update_gameplay
    # Controls
    @player.move_left  if Gosu.button_down?(Gosu::KB_LEFT)  || Gosu.button_down?(Gosu::KB_A)
    @player.move_right if Gosu.button_down?(Gosu::KB_RIGHT) || Gosu.button_down?(Gosu::KB_D)
    @player.move_up    if Gosu.button_down?(Gosu::KB_UP)    || Gosu.button_down?(Gosu::KB_W)
    @player.move_down  if Gosu.button_down?(Gosu::KB_DOWN)  || Gosu.button_down?(Gosu::KB_S)
    @player.shoot(@bullets) if Gosu.button_down?(Gosu::KB_SPACE)

    @player.update(@particles)
    @bullets.each(&:update)
    @enemies.each(&:update)
    @particles.each(&:update)

    # Garbage cleanup
    @bullets.reject!(&:dead)
    @enemies.reject!(&:dead)
    @particles.reject!(&:dead)

    # Enemy Spawner
    @spawn_timer += 1
    if @spawn_timer > [45 - (@wave * 3), 15].max
      type = rand < 0.3 ? :cruiser : :scout
      @enemies << Enemy.new(type)
      @spawn_timer = 0
    end

    # Difficulty progression
    @wave = (@score / 300) + 1

    # Bullet vs Enemy Collision
    @bullets.each do |bullet|
      @enemies.each do |enemy|
        if Gosu.distance(bullet.x, bullet.y, enemy.x, enemy.y) < 22
          bullet.instance_variable_set(:@dead, true)
          enemy.hit!
          10.times { @particles << Particle.new(bullet.x, bullet.y, Gosu::Color::YELLOW) }

          if enemy.dead
            @score += enemy.points
            20.times { @particles << Particle.new(enemy.x, enemy.y, enemy.color) }
          end
        end
      end
    end

    # Enemy vs Player Collision
    @enemies.each do |enemy|
      if Gosu.distance(enemy.x, enemy.y, @player.x, @player.y) < 30
        enemy.hit!
        @player.damage!(25)
        15.times { @particles << Particle.new(enemy.x, enemy.y, Gosu::Color::RED) }

        if @player.health <= 0
          30.times { @particles << Particle.new(@player.x, @player.y, Gosu::Color::WHITE) }
          @state = :game_over
        end
      end
    end
  end

  def draw
    # 1. Background Grid & Stars
    @stars.each do |s|
      Gosu.draw_rect(s[:x], s[:y], 2, s[:speed], Gosu::Color::GRAY, 0)
    end

    # 2. Draw Entities
    @particles.each(&:draw)
    @bullets.each(&:draw)
    @enemies.each(&:draw)
    @player.draw if @state == :playing

    # 3. Draw UI based on State
    case @state
    when :menu
      @hud.draw_menu
    when :playing
      @hud.draw(@player, @score, @wave)
    when :game_over
      @hud.draw_game_over(@score)
    end
  end
end

NeonStrikeGame.new.show