Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326071;
	b=uLSCyDOTAD7c+nbFxE1TYm5u3u98w7yqAIf3A8/iTDpwLgBBp6pWqpPZzCUIGTNRz0LO
	 A3w0KpUFugpBDacys1N0cdaD5d5yYsjexCjtfKmbarcHlg76EhQOBHhROEJyJ/T2Q/yUi
	 5GZb6CbFnhaAusU1Pkmn/oD5+lAf6QwwL0bldZIHBqtrOY6K4mGQZRbz8/inCKyGiJC8c
	 ol1KY8rvWSYudegeF9vF8Ute10hivG+oGDQOolq0CeqTX5pXnwVsntYLR5Er3Cv4UWcVP
	 DVd73KZjZ1GMlo74wmb6cXdQC+1b2/02ZYUG5Xn6JFziImBABCv8y1RxCI6E4fPQxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gMF9rizp2KjIO37H4NHn5CbsMNxgYyHeJ8VzMY0Yk5I=;
	b=DqbcFQskNLNqtiIT0WPk5htzUTd0UZMszAPYg/5qUUXgiMJMnhYxLTjQGQ299bHqHlN+
	 nVW0fFWnV9oh9kqM2eRW8rPn/+HNPzx2NgaPn5hHRMuivv2ldrdx69qgBqplcziiJR4Ar
	 PsWwwetI5YQN0sBS8YZ8xtUP94ndMS3SDguHsW0FXROu2P9ke+soBqMuRjF288TC4HA3z
	 TDF9No0ytKriKYvtOwtbxJ/Q32ElX1Nne8H9yTC6v40SlLsfdEeAD112Bc1pf59W3hcSJ
	 KM3c6eRs2KoxoAiNxbAefIM9j7HSAYNDur0hpy4nLMvfMDToFID0zikfulKaMGJNsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VD3ZVoRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE31606A32E;
	Tue, 15 Dec 2026 09:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VD3ZVoRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA171F00936;
	Tue, 15 Dec 2026 09:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326071;
	bh=gMF9rizp2KjIO37H4NHn5CbsMNxgYyHeJ8VzMY0Yk5I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VD3ZVoRqNaZK5CUYNvSsr/cm/snu/R3JmjL9bxiQ0MyrECJWOglHW8XGQwREcDyP4
	 U8nnj3gFPjBhgP3cgy4L6BDomayv4OYJtQbV4eCKi2H2TtNFd6cy0uPxEv651qtayq
	 3YwsohnyPxzPrJvJuUn3BRdSOPQ8OAnw49jJf3HBfw9CFqSSOeIwJdhCnp/jsEvu01
	 Rykzmov722eiEgmzPXZF2+CyJFQhDHFlhapTnTlxMJqxvnz5/LdzxwCf4YlyBuG+yx
	 K/6Kp2B5o4hXwN4vc2ofz6cjm3SsC0Wj1PW0nlOkisvp5BavkKQ+fGdc4/DvA64lGN
	 3NwNOwJh+yr6A==
Date: Tue, 15 Dec 2026 11:14:27 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: workflows@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs: submitting-patches: Remove the trimmed
 backtrace example
Message-ID: <20261215091427.GA32164@unreal>
References: <20261126-backtrace-timestamps-v2-1-7bae8dce162c@nvidia.com>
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
In-Reply-To: <20261126-backtrace-timestamps-v2-1-7bae8dce162c@nvidia.com>

On Thu, Nov 26, 2026 at 06:08:15PM +0200, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> The backtrace example lists bare function names in its call trace,
> without offsets or module names, and has no taint flags or module list.
> AI tools copy that format, which hides that an out-of-tree module was
> involved or that an in-kernel API was misused, especially a driver API
> that is not meant for general use.
> 
> Remove the example and keep the guidance text.
> 
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> ---
> Changes in v2:
> - Keep the section text and remove only the example.
> - Link to v1: https://patch.msgid.link/20261126-backtrace-timestamps-v1-1-0a645b25e5ae@kernel.org
> ---
>  Documentation/process/submitting-patches.rst | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)

Jonathan,

Can you please pick this patch?

Thanks
