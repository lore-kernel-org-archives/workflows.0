Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819663;
	b=WP/V+Uc0HTSnKzCnQlm7uG+5IslqTKroMCqOIU3lTTEBt0Lf1gDPPUrdZLzP1oSvv8dJ
	 wgWfhHetmxNGE+u0Kr2P7vHHyVspex2QyJ/K7r+A9vXMxhmhH058pT+FuqxCtWVdfE/YT
	 YIfWMr0GBYPItS0HlUiNavw4SHu1Aef7yExil4yQlRmJ0BG7kKZgVrjXec18zI0nanOth
	 IdsdqUgw3fm6vJyhxkizyuJ0aVJOSLsirczXmFJyTTU/aIj9dphtX44140In13fjMcjVr
	 wIlGIgnwMx6ijqw6gXNnQ1SXsCka/eMHouZpi6eQn4WrXwGNtkMX7mjiJZvK73ExUdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8+/wE5+g+OjSpA38r5p5yRjvduiFI/8fOGjyYc//b4g=;
	b=qc5LW37BAS1+3XEnUTocKVaflVjgsGkSj7SvWCvUymGloKB2ODgLa3BNgXOlrGW8PAji
	 tRNpDaUWdopVwE5G37VD1OCM9ZBIXr/hIugTXPDji0FfrfhMxLpmTCiqLwn1846702X1c
	 LnsspypgLDh0FkbrFiZlcOhk1GnHKFYyAwrD2VX9Dl1mxAq2OGen1iAN1JACqOVVIFxyL
	 oflmWZh9MbA/sr2frO9Z6RJXHu/7Ip6GD6ULFTZM2K5WExOMFdsdo/E9AoE+gaeZayyT5
	 86LkvhZaKrev5zjY/T4g0b2vyI+44AI6UqPGYJcwYNC6QZGin6WkYfbe/FBFxGDmvgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyto9+j6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1369606A32D;
	Wed,  9 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyto9+j6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9CE31F0092B;
	Wed,  9 Dec 2026 12:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819663;
	bh=8+/wE5+g+OjSpA38r5p5yRjvduiFI/8fOGjyYc//b4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Oyto9+j6sirtgxSB9sedecMz5Tp7OsQa86tNMn70xsDazrEeZWNVFEosXt/9gaq2g
	 ZieDgHlkJFO8YG6OtVu7258vadADxVNxi4n85DpQpCqynSApLfczzpnVWw//eN2vSU
	 zFJ040ekjrZNvslzvN0Dd5GyhTqSF4WE8jdXB196NswPloByfHX+VsfL7pY4URuFxy
	 n3PtqsGZzxGlmVD18/Duwzt4mIBFQRZRvWy7ChPAiNpxwdT/LJ10hVFLh6c7Rv8FbK
	 SPZd4zma7/+nUZneJ/MIBdZPoowpHrGxlqM69ChSBmhp5hLuB9pN124mhawZpAl7h3
	 o60uM8HK7Wqdw==
Date: Wed, 9 Dec 2026 12:34:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, w@1wt.eu, sashal@kernel.org, arighi@nvidia.com, 
	rostedt@goodmis.org, tj@kernel.org, konstantin@linuxfoundation.org, 
	laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] docs: coding-assistants: Tell assistants to
 search the lists for an earlier fix
Message-ID: <axlKqt4vRHvca-I7@gremlin>
References: <cover.1796791543.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 01:26:22AM -0500, Chris Down wrote:
> - Carry Lorenzo's Reviewed-by on both patches. Patch 2 changed quite a lot,
>   so Lorenzo, please say if you want to look again.

No you're good, you can carry them as you address other people's feedback,
unless it radically changes intent :)

--
Cheers, Lorenzo
