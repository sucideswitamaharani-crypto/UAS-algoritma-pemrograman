package main

import "fmt"

const ukuran = 4

var papan [ukuran][ukuran]string

// Menampilkan papan permainan
func tampilkanPapan() {
	fmt.Println("\n===== GAME TIC TAC TOE 4x4 =====")
	fmt.Println()

	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				fmt.Print(" . ")
			} else {
				fmt.Printf(" %s ", papan[i][j])
			}
		}
		fmt.Println()
	}
	fmt.Println()
}

// Memeriksa apakah pemain menang
func cekMenang(simbol string) bool {

	// Cek horizontal
	for i := 0; i < ukuran; i++ {
		for j := 0; j <= ukuran-4; j++ {
			if papan[i][j] == simbol &&
				papan[i][j+1] == simbol &&
				papan[i][j+2] == simbol &&
				papan[i][j+3] == simbol {
				return true
			}
		}
	}

	// Cek vertikal
	for i := 0; i <= ukuran-4; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == simbol &&
				papan[i+1][j] == simbol &&
				papan[i+2][j] == simbol &&
				papan[i+3][j] == simbol {
				return true
			}
		}
	}

	// Cek diagonal kanan bawah
	for i := 0; i <= ukuran-4; i++ {
		for j := 0; j <= ukuran-4; j++ {
			if papan[i][j] == simbol &&
				papan[i+1][j+1] == simbol &&
				papan[i+2][j+2] == simbol &&
				papan[i+3][j+3] == simbol {
				return true
			}
		}
	}

	// Cek diagonal kiri bawah
	for i := 0; i <= ukuran-4; i++ {
		for j := 3; j < ukuran; j++ {
			if papan[i][j] == simbol &&
				papan[i+1][j-1] == simbol &&
				papan[i+2][j-2] == simbol &&
				papan[i+3][j-3] == simbol {
				return true
			}
		}
	}

	return false
}

// Memeriksa apakah papan penuh
func cekSeri() bool {
	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				return false
			}
		}
	}
	return true
}

// Program utama
func main() {
	pemain := "X"

	fmt.Println("================================")
	fmt.Println("       GAME TIC TAC TOE 4x4")
	fmt.Println("================================")
	fmt.Println("Pemain 1 : X")
	fmt.Println("Pemain 2 : O")
	fmt.Println("Susun 4 simbol untuk menang!")

	for {
		tampilkanPapan()

		var baris, kolom int

		fmt.Printf("Giliran pemain %s\n", pemain)
		fmt.Print("Masukkan baris (1-4): ")
		fmt.Scan(&baris)

		fmt.Print("Masukkan kolom (1-4): ")
		fmt.Scan(&kolom)

		// Memeriksa input
		if baris < 1 || baris > ukuran ||
			kolom < 1 || kolom > ukuran {
			fmt.Println("Posisi tidak valid! Coba lagi.")
			continue
		}

		// Memeriksa kotak kosong
		if papan[baris-1][kolom-1] != "" {
			fmt.Println("Kotak sudah terisi! Pilih yang lain.")
			continue
		}

		// Mengisi papan
		papan[baris-1][kolom-1] = pemain

		// Memeriksa kemenangan
		if cekMenang(pemain) {
			tampilkanPapan()
			fmt.Printf("SELAMAT! PEMAIN %s MENANG!\n", pemain)
			break
		}

		// Memeriksa hasil seri
		if cekSeri() {
			tampilkanPapan()
			fmt.Println("PERMAINAN SERI!")
			break
		}

		// Mengganti pemain
		if pemain == "X" {
			pemain = "O"
		} else {
			pemain = "X"
		}
	}
}
