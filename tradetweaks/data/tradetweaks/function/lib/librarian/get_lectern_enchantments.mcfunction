execute unless function tradetweaks:lib/has_restocked run return fail

function soaplib:api/execute/positioned_at_jobsite.args { \
    callback: "tradetweaks:lib/librarian/get_lectern_enchantments.cb", \
    cb_args: {} \
}