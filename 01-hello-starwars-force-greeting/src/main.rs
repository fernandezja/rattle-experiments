fn get_starwars_force_greeting(name: &str) -> String {
    format!("The Force is strong with you, {}!", name)
}

fn main() {
    println!("{}", get_starwars_force_greeting("Yoda"));
}

#[cfg(test)]
mod tests;