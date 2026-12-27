use super::get_starwars_force_greeting;

#[test]
fn greets_yoda() {
    let actual = get_starwars_force_greeting("Yoda");

    assert_eq!(
        actual.as_str(),
        "The Force is strong with you, Yoda!"
    );
}

#[test]
fn greets_a_different_name() {
    let actual = get_starwars_force_greeting("Padawan");

    assert_eq!(
        actual.as_str(),
        "The Force is strong with you, Padawan!"
    );
}

#[test]
fn preserves_spaces_and_hyphens() {
    let actual = get_starwars_force_greeting("Obi-Wan Kenobi");

    assert_eq!(
        actual.as_str(),
        "The Force is strong with you, Obi-Wan Kenobi!"
    );
}