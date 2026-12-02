class HUD
  def initialize
    @font = Gosu::Font.new(20)
    @title_font = Gosu::Font.new(45)
  end

  def draw(player, score, wave)
    # Background Top HUD Panel
    Gosu.draw_rect(0, 0, 800, 40, Gosu::Color.argb(180, 15, 20, 30), 5)

    # Health Bar (Red/Green)
    Gosu.draw_rect(20, 12, 150, 14, Gosu::Color::GRAY, 6)
    hp_width = (player.health / player.max_health.to_f) * 150
    Gosu.draw_rect(20, 12, hp_width, 14, Gosu::Color::GREEN, 7)
    @font.draw_text("HP", 175, 10, 8, 0.8, 0.8, Gosu::Color::WHITE)

    # Shield Bar (Blue)
    Gosu.draw_rect(220, 12, 150, 14, Gosu::Color::GRAY, 6)
    sh_width = (player.shield / player.max_shield.to_f) * 150
    Gosu.draw_rect(220, 12, sh_width, 14, Gosu::Color::CYAN, 7)
    @font.draw_text("SHIELD", 375, 10, 8, 0.8, 0.8, Gosu::Color::WHITE)

    # Score & Wave
    @font.draw_text("SCORE: #{score}", 550, 10, 8, 1.0, 1.0, Gosu::Color::YELLOW)
    @font.draw_text("WAVE: #{wave}", 700, 10, 8, 1.0, 1.0, Gosu::Color::WHITE)
  end

  def draw_menu
    Gosu.draw_rect(0, 0, 800, 600, Gosu::Color.argb(210, 5, 5, 15), 10)
    @title_font.draw_text("NEON STRIKE", 240, 200, 11, 1.0, 1.0, Gosu::Color::CYAN)
    @font.draw_text("CYBER ASSAULT", 330, 260, 11, 1.0, 1.0, Gosu::Color::FUCHSIA)
    @font.draw_text("Press 'SPACE' to Launch Fighter", 260, 350, 11, 1.0, 1.0, Gosu::Color::WHITE)
    @font.draw_text("Controls: [WASD / Arrows] to Move | [SPACE] to Fire", 210, 400, 11, 0.8, 0.8, Gosu::Color::GRAY)
  end

  def draw_game_over(final_score)
    Gosu.draw_rect(0, 0, 800, 600, Gosu::Color.argb(220, 20, 0, 0), 10)
    @title_font.draw_text("SYSTEM FAILURE", 220, 200, 11, 1.0, 1.0, Gosu::Color::RED)
    @font.draw_text("FINAL SCORE: #{final_score}", 320, 270, 11, 1.2, 1.2, Gosu::Color::YELLOW)
    @font.draw_text("Press 'R' to Reboot Mission", 280, 360, 11, 1.0, 1.0, Gosu::Color::WHITE)
  end
end