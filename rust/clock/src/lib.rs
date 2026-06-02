use std::fmt;

const DAY: i32 = 24;
const HOUR: i32 = 60;

#[derive(Debug, PartialEq)]
pub struct Clock {
    minutes: i32,
}

impl Clock {
    pub fn new(hours: i32, minutes: i32) -> Self {
        let mut mins = 0;
        if (hours < 0) {
            mins += 1;
        }
        mins += (hours % DAY) * HOUR;
        mins += minutes;
        Clock { minutes: mins }
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        let mins = minutes % HOUR;
        Clock::new(0, self.minutes + mins)
    }
}

impl fmt::Display for Clock {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(
            f,
            "{:02}:{:02}",
            (self.minutes / HOUR) % DAY,
            self.minutes % HOUR
        )
    }
}
