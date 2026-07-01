use std::fmt;

const DAY: i32 = 24;
const HOUR: i32 = 60;

#[derive(Debug, PartialEq)]
pub struct Clock {
    hours: i32,
    minutes: i32,
}

impl Clock {
    pub fn new(hours: i32, minutes: i32) -> Self {
        Self::normalize(hours, minutes)
    }

    fn normalize(hours: i32, minutes: i32) -> Self {
        let mut m = minutes % HOUR;
        let mcarry = minutes / HOUR;
        let mut h = hours + mcarry;
        if m < 0 {
            m += HOUR;
            h -= 1;
        }
        h %= DAY;
        if h < 0 {
            h += DAY;
        }
        Clock {
            hours: h,
            minutes: m,
        }
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        Clock::new(self.hours, self.minutes + minutes)
    }
}

impl fmt::Display for Clock {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{:02}:{:02}", self.hours, self.minutes)
    }
}
