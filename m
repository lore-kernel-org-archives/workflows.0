Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535676;
	b=uU4+o23xPD71ouOZaPB0swjI1s3kpaDzFpsBbYXfGcKIEn30h6nBC2g1KUiy/4K/N/X4
	 M/PDBYD7MGmYiIVDls7eKlRK8zU1MvbW/PTwPPbWv9qabPCHRriTCJSih/Nt38RHJ+icD
	 vGwWV6BYmOVkKq/A8KEHmgm/jJ0IdYf0Ya+ddgDdQ4ZFQOuZyAU0WQwpiP9RYynpCTeyY
	 GLDD95+IUwG5nb5M0SC1Ct5kX2nwOsZL3qDxpJZt4ri42Az78ZIGencOKgEyyTZPqd66V
	 SL2BwKpDVL9kTlWBFept9pEFrus2MrTjsg7uq7pmgnb4ZZrDUSNxQofTqKwrBI0in2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535676;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=UeyRqHL7hxY+TnQ+hiV5Jg5vrLZy+cGtqTCLF+rxVEc=;
	b=KZreu70ppg/JXH0d1lkZ8R+XJ/hG42zPAj7CD0G+lHvxYGOfUDnOp98z9VOb0wKkcJAZ
	 Q6cp+h5qC0cvwpDFLVRXIBsIu/4T3HTwZ+1ctErlQlkxJ7VyWRdbkgFZg9WxLRH50MOS9
	 qWS/liNO3xu+73CchaIxUxX3//ht/fd2r6l8tLOj0djVZoU4cqlnzYD0/4GN4UR87tVa6
	 Dpaz2hwT3+hKqXSdIL6CAmipHqCBGUlF46P13Nld4DCcLTTMC01H05ZTGamZF2terFph1
	 KpvNfabvB83dK/PKDoCPE2dkDIshZtrjWvhpxuaVb7e5X5MLk8rsO+HpLhisNgcsjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=akkNLseB;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855A2606A6A8;
	Thu, 17 Dec 2026 19:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855A2606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=akkNLseB
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 39F5B4065D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797535658; bh=UeyRqHL7hxY+TnQ+hiV5Jg5vrLZy+cGtqTCLF+rxVEc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=akkNLseBX5xLGitzOqhNbF1/x4r3f3SZtAR740i709a64yYqKWZEo0Pgs2k1XHgvv
	 lJmmy3OtMMUHZM3VHuw4KvETsdQDsiV6rMv7uMp4ELI5EFTbxI5+CIwA6GoRCPgEVm
	 O2AcYxXVcCsbfO7GARDO+J1Upie3cVmmTavJLd2sjAFNQs8MKClfqWWrX1HmWK/FWZ
	 MJ5oifendyi1oShF1tXCNlycxv/FzYbw/zXJxd6dpLO5+hZs4QenR4NlFX+ZhCQmO1
	 +xLejJ56mx3WsfXSQ2gFTxK7D4a+H40WzXOUVf/kzQxoKtm2nRSvi7a/ay3DTc/kXC
	 emacrh/Je82UQ==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 39F5B4065D;
	Thu, 17 Dec 2026 19:27:38 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Leon Romanovsky <leon@kernel.org>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: workflows@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs: submitting-patches: Remove the trimmed
 backtrace example
In-Reply-To: <20261126-backtrace-timestamps-v2-1-7bae8dce162c@nvidia.com>
References: <20261126-backtrace-timestamps-v2-1-7bae8dce162c@nvidia.com>
Date: Thu, 17 Dec 2026 12:27:37 -0700
Message-ID: <877bh7pv12.fsf@trenco.lwn.net>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Leon Romanovsky <leon@kernel.org> writes:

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
>
> diff --git a/Documentation/process/submitting-patches.rst b/Documentation/process/submitting-patches.rst
> index 85ba046d66fbf..50e47b3861c18 100644
> --- a/Documentation/process/submitting-patches.rst
> +++ b/Documentation/process/submitting-patches.rst
> @@ -771,14 +771,7 @@ stack dumps.
>  
>  Therefore, the most useful backtraces should distill the relevant
>  information from the dump, which makes it easier to focus on the real
> -issue. Here is an example of a well-trimmed backtrace::
> -
> -  unchecked MSR access error: WRMSR to 0xd51 (tried to write 0x0000000000000064)
> -  at rIP: 0xffffffffae059994 (native_write_msr+0x4/0x20)
> -  Call Trace:
> -  mba_wrmsr
> -  update_domains
> -  rdtgroup_mkdir
> +issue.
>  

Applied, thanks.

jon
