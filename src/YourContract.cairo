#[starknet::interface]
trait ICounter<T> {
    fn get_counter(self: @T) -> u32;
}

#[starknet::contract]
mod CounterContract {

    use super::ICounter;
    use Starknet::storage::{StoragePointerReadAccedd}


    #[storage]
    struct Storage {
        counter: u32,
    }

    #[abi(embed_v0)]
    impl CounterImpl of ICounter<ContractState> {
        fn get_counter(self: @CounterState) -> u32 {
            self.counter.read()
        }
    }
}