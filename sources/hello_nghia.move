module hello_nghia::hello_world {
    use std::string::{Self, String};
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};

    public struct HelloObject has key, store {
        id: UID,
        text: String
    }

    public entry fun mint(ctx: &mut TxContext) {
        let object = HelloObject {
            id: object::new(ctx),
            text: string::utf8(b"Chao Nghia ITC!")
        };
        transfer::public_transfer(object, tx_context::sender(ctx));
    }
}