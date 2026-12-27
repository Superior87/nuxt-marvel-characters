import { createClient } from '@supabase/supabase-js'
import type { H3Event } from 'h3'

export function createSupabaseClient(event: H3Event) {
  const config = useRuntimeConfig(event)
  const { supabaseUrl, supabasePublishableKey } = config.public

  if (!supabaseUrl || !supabasePublishableKey) {
    throw createError({
      statusCode: 500,
      statusMessage: 'Supabase is not configured'
    })
  }

  return createClient(supabaseUrl, supabasePublishableKey, {
    auth: {
      persistSession: false,
      autoRefreshToken: false
    }
  })
}
