
/// You will be given the name of a class (a string) and an array of extensions.
/// The extensions are to be used to load additional classes to the class. The
/// strength of the extension is as follows: Let CAP be the number of the uppercase
/// letters in the extension's name, and let SM be the number of lowercase letters 
/// in the extension's name, the strength is given by the fraction CAP - SM. 
/// You should find the strongest extension and return a string in this 
/// format: ClassName.StrongestExtensionName.
/// If there are two or more extensions with the same strength, you should
/// choose the one that comes first in the array.
/// For example, if you are given "Slices" as the class and an array of the
/// extensions: ['SErviNGSliCes', 'Cheese', 'StuFfed'] then you should
/// return 'Slices.SErviNGSliCes' since 'SErviNGSliCes' is the strongest extension 
/// (its strength is -1).
/// Example:
/// >>> Strongest_Extension(class_name: "my_class", extensions: ["AA", "Be", "CC"])
/// "my_class.AA"
func Strongest_Extension(class_name: String, extensions: [String]) -> String {
 
    var class_str = class_name.uppercased()
    var strongest_str = class_str
    var strongest_ext = ""
    var strongest_strength = 0
    
    for ext in extensions {
        var ext_str = ext.uppercased()
        var ext_strength = 0
        
        for (i, c) in ext_str.enumerated() {
            if c.isLetter() {
                ext_strength += 1
            }
        }
        
        if ext_strength > strongest_strength {
            strongest_str = ext_str
            strongest_ext = ext
            strongest_strength = ext_strength
        }
    }
    
    return class_name + "." + strongest_str
}