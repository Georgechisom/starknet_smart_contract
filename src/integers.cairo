fn unsigned_integers() {
    let __a: u8 = 255;
    let __b: u16 = 65535;
    let __c: u32 = 4294967295;
    let __d: u64 = 18446744073709551615;
    let __e: u128 = 340282366920938463463374607431768211455;
    let _f: u256 = 115792089237316195423570985008687907853269984665640564039457584007913129639935;

    let _g = 255_u8;
    let _h = 65535_u16;
    let _i = 4294967295_u32;
    let _j = 18446744073709551615_u64;
    let _k = 340282366920938463463374607431768211455_u128;
    let _l = 115792089237316195423570985008687907853269984665640564039457584007913129639935_u256;

    let _m: usize = 4294967295;
    let _n = 4294967295_usize;
}

fn signed_integers() {
    let _a: i8 = -128;
    let _b: i16 = -32768;
    let _c: i32 = -2147483648;
    let _d: i64 = -9223372036854775808;

    let _g = -128_i8;
    let _h = -32768_i16;
    let _i = -2147483648_i32;
    let _j = -9223372036854775808_i64;
    let _k = -1701411834604692316873703715884105728_i128;

}

#[ cfg(test) ]
mod tests {
    use super::*;
    use alexandria_math::fast_power::fast_power;
    use alexandria_math::fast_root::fast_sqrt;

    #[test]
    fn test_basic_uint_arithemetic() {
        let a: u8 = 3;
        let b: u8 = 5;

        assert!(a + b == 8);
        assert!(b - a == 2);
        assert!(a * b == 15);
        assert!(b / a == 1);
        assert!(b % a == 2);
    }

    #[test]
    fn test_signed_integers() {
        signed_integers();
    }

    #[test]
    #[should_panic]
    fn test_uint_overflow_protection() {
        let a: u8 = 255;
        let b: u8 = 1;
        a + b;

    }

    #[test]
    #[should_panic]
    fn test_uint_underflow_protection() {
        let a: u8 = 255;
        let b: u8 = 1;
        a + b;
    }

    #[test]
    fn test_mixing_types_success() {
        let a: u8 = 3;
        let b: i8 = 5;
        
        assert!(a + b.try_into().unwrap() == 8);
    }

    #[test]
    #[should_panic]
    fn test_mixing_types_failure() {
        let a: u8 = 3;
        let b: i8 = -5;
        
        assert!(a + b.try_into().unwrap() == 8);
    }

    #[test]
    fn test_advanced_math() {
        let a: u32 = 4;
        assert!(fast_power(a, 2) == 16);
        assert!(fast_sqrt(a.try_into().unwrap(), 1) == 2);
    }
}
