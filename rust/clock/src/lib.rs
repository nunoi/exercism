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
        // handle rollover minutes
        let mut h = minutes / HOUR;
        // handle negative minutes
        let mut m = minutes % 60;

        if m < 0 {
            m += HOUR;
            h -= 1;
        }

        // handle rollover hours
        h = (h + hours) % DAY;
        // handle negative hours
        if h < 0 {
            h += DAY;
        }

        // mins += (h % DAY) * HOUR;
        // mins += m;
        Clock {
            hours: h,
            minutes: m,
        }
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        let mut mins = 0;
        if minutes < 0 {
            let h = minutes / HOUR;
            mins = (minutes + HOUR);
        } else {
            mins += minutes;
        }
        Clock::new(0, self.minutes + mins)
    }
}

impl fmt::Display for Clock {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{:02}:{:02}", self.hours, self.minutes)
    }
}
