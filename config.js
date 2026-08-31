// CẤU HÌNH SUPABASE
// Dán Project URL và Publishable/Anon key tại đây.
// KHÔNG dùng Service Role Key trong website.

const SUPABASE_URL = "https://fedxydwspyetomedxywf.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_JdTzAEVxtK5eCUxIGCLpPw_8EAlToga";

const SUPABASE_ENABLED =
    typeof SUPABASE_URL === "string" &&
    SUPABASE_URL.startsWith("https://") &&
    !SUPABASE_URL.includes("DAN_PROJECT_URL") &&
    typeof SUPABASE_ANON_KEY === "string" &&
    SUPABASE_ANON_KEY.length > 20 &&
    !SUPABASE_ANON_KEY.includes("DAN_ANON_KEY");
