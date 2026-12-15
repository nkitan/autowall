use chrono::{DateTime, Local};
use std::time::SystemTime;

pub fn get_current_datetime() -> DateTime<Local> {
    let datetime: DateTime<Local> = SystemTime::now().into();
    datetime
}
