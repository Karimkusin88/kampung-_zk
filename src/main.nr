// Sirkuit Identitas Warga Kampung Web3
fn main(umur_rahasia: u32, pin_warga: Field, batas_umur_publik: pub u32) {
    // 1. Sistem ngecek apakah umurnya memenuhi syarat (misal: minimal 18 tahun)
    // Angka umur aslinya tetap jadi rahasia!
    assert(umur_rahasia >= batas_umur_publik);

    // 2. Sistem ngecek apakah dia punya PIN warga yang valid
    // (Di dunia nyata nanti kita pakai fungsi Hash, ini versi simpelnya)
    assert(pin_warga != 0);
}

// ==========================================
// BAGIAN TESTING (Biar nggak usah generate proof berat)
// ==========================================

#[test]
fn test_warga_valid() {
    // Simulasi: Umur dia 25 (rahasia), PIN 999 (rahasia), Syarat minimal 18 (publik)
    main(25, 999, 18);
}

#[test(should_fail)]
fn test_warga_bocil() {
    // Simulasi: Hacker/bocil nyoba masuk. Umur 15, Syarat 18. Pasti ditolak sistem!
    main(15, 999, 18);
}

#[test(should_fail)]
fn test_bukan_warga() {
    // Simulasi: Umur cukup (20), tapi nggak punya PIN warga (0)
    main(20, 0, 18);
}
