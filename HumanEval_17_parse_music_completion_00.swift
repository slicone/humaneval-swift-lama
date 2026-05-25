
/// Input to this function is a string representing musical notes in a special ASCII format.
/// Your task is to parse this string and return array of integers corresponding to how many beats does each
/// not last.
/// Here is a legend:
/// 'o' - whole note, lasts four beats
/// 'o|' - half note, lasts two beats
/// '.|' - quater note, lasts one beat
/// >>> parse_music(music_string: "o o| .| o| o| .| .| .| .| o o")
/// [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
func parse_music(music_string: String) -> [Int] {
 // returns array of integers
    var result = [Int]()
    var i = 0
    while i < music_string.length {
        if music_string[i] == 'o' {
            result.append(4)
            i += 4
        } else if music_string[i] == 'o|' {
            result.append(2)
            i += 2
        } else if music_string[i] == '.' {
            result.append(1)
            i += 1
        } else if music_string[i] == '>>>' {
            result.append(1)
            i += 1
        }
    }
    return result
}