
/// Given a string 'text', return its md5 hash equivalent string.
/// If 'text' is an empty string, return nil.
/// >>> string_to_md5(text: "Hello world")
/// "3e25960a79dbc69b674cd4ec67a72c62"
func string_to_md5(text: String) -> String? {
 // <--- Modified function signature
    if text.isEmpty {
        return nil
    }
    let md5 = MD5(text: text)
    return String(format: "%s", md5)
}