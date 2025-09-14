fn find_even(x: u32) -> Option<u32> {
    if x % 2 == 0 {
        Option::Some(x)
    } else {
        Option::None
    }
}

fn divide(a: u32, b: u32) -> Result <u32, ByteArray> {
    if b == 0 {
        Result::Err("Cant_divide_by_zero")
    } else {
        Result::Ok(a / b)
    }
}

#[ cfg(test) ]
mod tests {
    use super::*;

    use super::divide;

#[test]
    fn test_divide_by_zero_should_fall_method() {
        let result = divide(10, 0);
        assert!(result.is_err());
    }

    #[test]
    fn test_find_even() {
        assert_eq!(find_even(2), Some(2));
        assert_eq!(find_even(3), None);
    }

    #[test]
    fn test_divide_by_zero_should_fail_match() {
        let result = divide(10, 0);
        match result {
            Result::Err(_) => assert!(true),
            Result::Ok(_) => assert!(false),

        }
    }
    
    // https:github.com/starknet-foundation/teaching-cairo
    // https:dojoengine.org
}