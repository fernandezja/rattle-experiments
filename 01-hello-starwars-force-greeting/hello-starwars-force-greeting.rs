fn get_starwars_force_greeting(name: &str) -> String {
    format!("The Force is strong with you, {}!", name)
}

fn main() {
    let greeting = get_starwars_force_greeting("Yoda");
    println!("{}", greeting);
}