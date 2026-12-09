Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797596;
	b=njnhZnDVCcU5hwsgxu/PE8U6336SycvwLIq+/A7t4rYCbLD65zQAuBRUHAuTJN7uus8l
	 2VpeaRGTIRZY6pYe3GhmTTwJZ04nk7zL1rgJzDnWMSyjGCK+/oWUoNITS9RQDXt7PSFKu
	 uXrb6IKYu5sEhIC36jldr3lgBHI5BTxMb4HGbdeJzwJxCoQbtVC4P/bWSQw+MNSVxY6tq
	 2eAAH7axXA70L4PD6jUtGI4a9CN39MqET29UK4FmPWvitOq9hDNuQ1LfvBqbVSMkDQGiD
	 eN8NfwQOL0YpAG9+3qxcgyIa8OA376SEPfyXjqqoxaUi+s1ZfValWLfV4qeuixMh/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
	b=i0IRECuTcYen6FE/YnNleXlHD9wA/kTe1AGd32Juf2EmN9yxrqRs5z/z8ND7l62ZJQkK
	 PCbv/54V/U365Y84dsBTsJx4MtQV7e6izFnsXRGWAu/Uc/B2LXEmSg1ZLbzEg2Zp8c+W6
	 MIxpoQs8qSlbi9qJGOWlJPPR20dqGAI9Ki4oJ9kreqECih/tsTqEZS9LsQkwmnNr5A4gm
	 amsb/h+jVooUCxwRTjsCIyyxQNGF8V9E10DS9sJsx657Z73XXwKRGqe11+p2cosFs9Tw9
	 eXyFVzEBF7PEu7u/rGKzV+UbMOAIxQTRLM+08liCcN6/PO2PAcxrcqf/n3ldzBvPQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvstRiSc;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B807606A336
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 06:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B807606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvstRiSc
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67da3d03263so401787d50.1
        for <workflows@vger.kernel.org>; Tue, 08 Dec 2026 22:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797595; x=1797402395; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
        b=dvstRiScWAh3P6OaSqVcK9nFX8++h36JefbCqlVj26ESUrAwSAwDcBidX6//5dHJyH
         vKSrsZwCnr7hA4p7NcPvBHThUn0d9MMhz0yqcWyzqKMXuNF4rzE22ZSurCBCa+EfZo4D
         oeZ2ZeFCU1zGHlSeRrJF+de/eCf3S5lU12zyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797595; x=1797402395;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
        b=dTuucX9tZBNmZkO+VDD8sHjuYVW3LyzKzUIEJGb+smde2EU5y1/L96TjIhi8Puf3HB
         hOaFXP5XQBPs8Npixb0wvCGY+vrS0NKoh/j7q/rzxnc6FrD06mIfz2zco/g4cn3oKa2u
         cCz1oVQuh9C09mlCZDfubgagpLNKJKFkmJUEMtfA4X8NpE8PPTLK38YBY0L0bMmV1Kzr
         kCljLe2gMATTOPB7KMQHrtYZy72fjGEZNH1s1hLG0MbCLMRqAx412PWWYh6sr/JSa8Qk
         /rz6pdj7I+zpiiSoth/7x75ooWi5oUvkymrHNqB1ZpZrK/c3b5h0qYCGNo5IwPGu7+6n
         Uc6Q==
X-Forwarded-Encrypted: i=1; AL+hErH5z9WvEo6QmtUWL4OsNU7dflV01MDEHy+S7udHiv1+pYBxjhywz7J72AtD6UhS2ooiUzSYkydAXrQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z87kJiZ6MT0zbxTBTS+5s0lru/mkC+VKDZOXqBG1h1+BiW1GYVL
	kNnxuZ9mxfmuTCFo97lIsw6Te2IuYhMNCXxJZLJhUriPyQIlkbgFqpLSqAEJCwSFQgE=
X-Gm-Gg: AZFdTZehQJjTFh4PWCjyWRLNDPrza+WbvtkAQvHJ40I5/BhmYGJh2JB1P7E1VgIyOqB
	UE1MfrHgwnVcBcCHCfD1HrN66F94WOGfJ2WUuwFZlsf5qnmBUaZONxME2yAz9vkitqarIOUp/P1
	ItgYm8bp1SysR4lSmVX7/YM0cBE+sP9CoEweJ2ADW7EGaKMrJrlknCHl8T2vf5Il4lSuzHY22ZT
	JK4yOzNWyijcKvNFxPQchfGKStmidq19dpvHhF7wxidcWXGXDywHN7kcxRDxp956GC4yTXHWq00
	81jfi9j/UnYmKCL0oTR8Ytck+AxMltlUMorqw7BTFGTzALrn2hH8VIshXLg+5b89d9yzGtKJ6Sr
	kZ6TQYDc0Mj/eTqUwF2q6WhzO1uv74VXvGTn6sRiEurwQfBEcqbPU9AzckIRcIJNrE4ZmId9EiG
	csxcVg/fOHn8wNn5UM0/8n6g+a6wT2OJjL36PPDPoapwhGFMUUBD+WhXE9GEBMvjd+jR75jeV4C
	x2oEp+vumPwhOLeOwC8lZl1SNvP3k2ry/I8nTnhs0fZfNW+gIB+rH23mVxYxrW55VHVF8m5rchG
	sZ/13EQKBTFLsTPBD64O+rA1uVNk0ueoLlACs0nm8qlalbcys10ZOvVPu+zvP587j5eEoaJXuqz
	EoXOUad/WKUalq8UI3GhERaGev2Bu6VGPQFN/RKNMU+XX8CdRWbyvjvMaiGIYCqsK3wPRMCSW+B
	zOY+2jU0iixfLQQ8HZE1tRXoFEh4ZNlDRGSSIl0DnG+tMMr4Y9ZzsRz+pGGoLvGpEqZwNp9sbed
	L7kFoNFuRBmp2E3tfhgvi1jJNuvARgvebq52rFR
X-Received: by 2002:a05:690e:1c1d:b0:679:a8f4:afb8 with SMTP id 956f58d0204a3-6802db58b94mr547502d50.114.1796797595012;
        Tue, 08 Dec 2026 22:26:35 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cb4e8sm6119087b3.31.2026.12.08.22.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:33 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:30 -0500
From: Chris Down <chris@chrisdown.name>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, arighi@nvidia.com, rostedt@goodmis.org, tj@kernel.org,
 ljs@kernel.org, laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <179674062993.79773.12632156565287114476.b4-review@b4>
References: <cover.1796704776.git.chris@chrisdown.name>
 <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
 <179674062993.79773.12632156565287114476.b4-review@b4>
Message-ID: <axj0lpK1cDdA_Hp1@chrisdown.name>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Konstantin Ryabitsev writes:
>I think `lei` is unlikely to be installed locally, so I would replace
>`lei q` with a curl call:

Good point, thanks. I've switched to curl with the search prefixes you
listed, and added b4 mbox --minimize with the curl fallback, in v2.
