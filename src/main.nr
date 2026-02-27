use dep::std;

// Web3 Village Claim Circuit (Anti-Double Claim)
fn main(
    secret_age: u32, 
    secret_pin: Field, 
    public_age_limit: pub u32, 
    program_id: pub Field
) -> pub Field {
    
    // 1. Verify age requirement and community membership
    assert(secret_age >= public_age_limit);
    assert(secret_pin != 0);

    // 2. Generate Nullifier using Pedersen Hash (native to Noir std)
    // The system combines the Secret PIN and Program ID into a Public Hash
    let nullifier = std::hash::pedersen_hash([secret_pin, program_id]);

    // Expose the nullifier to the public state
    nullifier
}

// ==========================================
// TEST CASES (TDD)
// ==========================================

#[test]
fn test_valid_claim() {
    // Villager age 25, PIN 999, claiming program ID 1 (Min age 18)
    let generated_nullifier = main(25, 999, 18, 1);
    
    // Ensure the system successfully outputs a unique code
    assert(generated_nullifier != 0);
}

#[test(should_fail)]
fn test_underage_claim_rejected() {
    // Age 15 trying to claim program ID 1 (Min age 18)
    let _ = main(15, 999, 18, 1);
}
