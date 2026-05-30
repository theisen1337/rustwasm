use macroquad::prelude::*;

struct Ball {
    pos: Vec2,
    vel: Vec2,
    radius: f32,
    color: Color,
}

impl Ball {
    fn new(x: f32, y: f32, radius: f32, color: Color) -> Self {
        Self {
            pos: vec2(x, y),
            vel: vec2(
                rand::gen_range(-200.0, 200.0),
                rand::gen_range(-200.0, 200.0),
            ),
            radius,
            color,
        }
    }

    fn update(&mut self, dt: f32) {
        self.pos += self.vel * dt;

        let w = screen_width();
        let h = screen_height();

        if self.pos.x - self.radius < 0.0 {
            self.pos.x = self.radius;
            self.vel.x = self.vel.x.abs();
        } else if self.pos.x + self.radius > w {
            self.pos.x = w - self.radius;
            self.vel.x = -self.vel.x.abs();
        }

        if self.pos.y - self.radius < 0.0 {
            self.pos.y = self.radius;
            self.vel.y = self.vel.y.abs();
        } else if self.pos.y + self.radius > h {
            self.pos.y = h - self.radius;
            self.vel.y = -self.vel.y.abs();
        }
    }

    fn draw(&self) {
        draw_circle(self.pos.x, self.pos.y, self.radius, self.color);
    }
}

fn window_conf() -> Conf {
    Conf {
        window_title: "Rust 2D → WASM".to_owned(),
        window_width: 800,
        window_height: 600,
        ..Default::default()
    }
}

#[macroquad::main(window_conf)]
async fn main() {
    let mut balls = vec![
        Ball::new(200.0, 200.0, 30.0, RED),
        Ball::new(400.0, 300.0, 40.0, BLUE),
        Ball::new(600.0, 400.0, 25.0, GREEN),
        Ball::new(300.0, 450.0, 35.0, YELLOW),
    ];

    loop {
        clear_background(Color::from_rgba(18, 18, 28, 255));

        draw_text(
            "Rust 2D → WASM on GitHub Pages",
            20.0,
            40.0,
            28.0,
            WHITE,
        );
        draw_text(
            "Click to add a ball · ESC to remove last",
            20.0,
            70.0,
            18.0,
            GRAY,
        );

        if is_mouse_button_pressed(MouseButton::Left) {
            let (mx, my) = mouse_position();
            let colors = [RED, BLUE, GREEN, YELLOW, PURPLE, ORANGE, PINK, SKYBLUE];
            let color = colors[balls.len() % colors.len()];
            balls.push(Ball::new(mx, my, rand::gen_range(20.0, 45.0), color));
        }

        if is_key_pressed(KeyCode::Escape) && balls.len() > 1 {
            balls.pop();
        }

        let dt = get_frame_time();
        for ball in &mut balls {
            ball.update(dt);
            ball.draw();
        }

        next_frame().await;
    }
}
