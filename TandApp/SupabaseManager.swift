//
//  SupabaseManager.swift
//  TandApp
//
//  Created by Alumno on 28/04/26.
//


//
//  SupabaseManager.swift
//  TandApp
//

import Foundation
import Supabase

class SupabaseManager {
    static let shared = SupabaseManager()
    
    let client: SupabaseClient
    
    private init() {
        client = SupabaseClient(
            supabaseURL: URL(string: "https://jtdtfgjxvfvgemhhtxpm.supabase.co")!,
            supabaseKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp0ZHRmZ2p4dmZ2Z2VtaGh0eHBtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgwOTM4MDgsImV4cCI6MjA5MzY2OTgwOH0.rjsFNByzt8d-52aTm0DlDPhUrAuQP1UvUF0WX7tuM8M"
        )
    }
}
