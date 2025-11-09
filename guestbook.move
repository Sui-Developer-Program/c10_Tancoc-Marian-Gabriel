module guestbook::guestbook;

use std::string::String;

public struct Message has store {
    author: address,
    content: String,
}

public struct Guestbook has key {
    id: UID,
    no_of_message: u64,
    messages: vector<Message>,
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        id: object::new(ctx),
        no_of_message: 0,
        messages: vector::empty<Message>(),
    };

    sui::transfer::share_object(guestbook);
}

public fun add_message(guestbook: &mut Guestbook, message: Message) {
    guestbook.no_of_message = guestbook.no_of_message + 1;
    guestbook.messages.push_back(message);
}

public fun create_message(content: String, ctx: &mut TxContext): Message {
    Message {
        content,
        author: ctx.sender(),
    }
}

/*
sui client ptb --gas-budget 2000000 --move-call 0xf1be2531cf3940a58f149e71f1c7c4c49444ee1c4e0177fd9723d02a6de01c19::guestbook::create_message "'Hello from PTB'" --assign "msg" --move-call 0x45d372a0dd64e0ceccba86ab3c6c9170418a8ae4c4a50ead4065ab46860285fe::guestbook::add_message "@0xa8c3d7f653367686c2b02b0064c21067b613e5e0831bd7aea9f188e9dbd95db5" "msg"

*/