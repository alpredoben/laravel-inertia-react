import React from "react";
import { Head } from "@inertiajs/react";

export default function Welcome() {
    return (
        <>
            <Head>
                <title>Welcome</title>
            </Head>
            <div className="min-h-screen flex flex-col items-center justify-center bg-gray-100">
                <h1 className="text-4xl font-bold mb-4">
                    Welcome to the Application
                </h1>
                <p className="text-lg text-gray-700">
                    This is the welcome page.
                </p>
            </div>
        </>
    );
}
