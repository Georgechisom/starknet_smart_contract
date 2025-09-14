#[cfg(test)]
mod tests {

    #[test]
    fn test_implicit_vs_explicit() {
        let a = 5;
        let b: felt252 = 5;

        assert!(a == b)
    }

    #[test]
    fn test_arithmetic(){
        let a: felt252 = 4;
        let b: felt252 = 2;

        assert!(a + b == 6);
        assert!(a - b == 2);
        assert!(a * b == 8);
        // assert!(a / b == 2);
        // assert!(a % b == 0);
    }

    #[test]
    #[ignore]
    #[should_panic]
    fn test_overflow_felt_should_panic() {
        // p = 36185634535639576739305947488584785940937574202838475644
        let p_div_by_ten = 36185634535639576739305947488584785940937574202838475644;
        p_div_by_ten * 100;
    }

    #[test]
    #[should_panic]
    fn test_overflow_u256_should_panic() {
        //2^256 = 115792089237316954235709850068790785283884998834572103948577435747829294849539935
        let max_256: u256 = 11579208923731695423570985006879078528388499883453948577435747829294849539935;
        max_256 * 100;
    }

    #[test]
    fn test_short_string() {
        let short_string: felt252 = 'a';  //felt can only store max of 51 character
        assert!(short_string == 97);
    }

    #[test]
    fn test_byte_array() {
        let byte_array: ByteArray = "This is a longer";
        assert!(byte_array.len() == 16)
    }
}