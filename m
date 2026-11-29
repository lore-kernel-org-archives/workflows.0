Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958001;
	b=In22BDpBZSe4kM0ET2pq+xQkpoJlj4MxWdiaOJehkxPPFhwdAAPsekdy9KuRHvr4h92I
	 eGuCP8Rtoy6nYS3lnnjAJ6XorDMu4fsK1Hh1TQlgFxaj7fIbY26YK9CXx0DFp2gOBMsy5
	 uimJ/axGtDEDboWthqQgMdG2fvi8YsnSWFaFqaVaSMaaVl3yJOSHds6Zbo6zjauAYrPAK
	 jmwzqKDkLx8wsFpDcJpuvqd2fzvy3zB5Ha53Wn+Nq2FSLCwwUivOs6sUDIoy/269lpB7G
	 V9zl6ENXdmMQKIWw17QjxWVwcJTPTWz8fu+2C+/xnYdbPbNJbCxCoatQ0xZEclubjGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958001;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oyeeDkqJKxt5Wa9N7cXp6NaUb/I+z1pIB8t/ORtBFRQ=;
	b=EdWeHqj2gj0QhEp6yR0hw3uVAiHoeZDMVwnAlUPUXdh3QgN3P2QRd/RtdkpmrCQfQjWy
	 9NjDGS8HV3jp2VU7S/2POuTYRz8L27uTKg9PEtrtVuCQgrF2J6KbPRFqvnmV9gyi2g9/8
	 XD/6U8/gsI0L+OXv+2sq65uSWC1i9N6XS98R5V/ceE9QgpClePwM5xQ0xkGmnl40PYTZO
	 UVGCs3laeyAjCPP31Ws2A/xEUmXxZgxheA3i+f95guNO+9djCpNv1AGGZRT52dueuMZ7q
	 +kDpQyYneyddiy8DUjkf9h4cYmjMtZZJcpB7qe5x2pNkXufiONCeSYOnnJqJSFpiYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFnGZNGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F35606A31C;
	Sun, 29 Nov 2026 13:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFnGZNGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C626F1F00896;
	Sun, 29 Nov 2026 13:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795958001;
	bh=oyeeDkqJKxt5Wa9N7cXp6NaUb/I+z1pIB8t/ORtBFRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MFnGZNGmrw2Km2+siy62weMTloYBXQau8SUIg1lG7mH9WP7lVdidyaRU0FscA05P2
	 NRhj7YvTG9iHg6Pyz0f7pkmYyNxStJfY1eqyTu5pa19p3RaIRP00aH7M1e1EyDwsI3
	 gPaV78ULyt8Krf3EmMpDspf5axo8Q4EePUgA/HrT9P+t9amzOzwhQ9Q2gK4qMuH59K
	 PeLI1rUzXjrPur2ND4Va0GV6JAPSU9WV6YleECIuAwzDDh5M8aEMndCSdm2CTZRZJT
	 TZ88fzaJ+Q7gR9pr+Us4BCR4Xp8b/mArDN9LhxAMSRyZg0QoTGUFJ6Hu7nfspK1OMD
	 GunWbSiLgtfGw==
Date: Sun, 29 Nov 2026 15:13:17 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Willy Tarreau <w@1wt.eu>, Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>, David Hildenbrand <david@kernel.org>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261129131317.GI774860@unreal>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local>
 <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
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
In-Reply-To: <awlCy3vDs0fKx1ku@gremlin>

On Fri, Nov 27, 2026 at 09:18:34AM +0000, Lorenzo Stoakes (ARM) wrote:
> +cc Laurent who is probably interested in this and AI policy stuff in general.

<...>

> P.S. I see you have cc'd (what I assume are) a list of interested parties/those
> who contributed AI-related documentation, as a member of both of those cohorts,
> could I ask to be included going forwards please? :)

Just subscribe to workflows@vger.kernel.org. It's all about AI these days.

Thanks

> 
> I suspect Laurent might want to be too?
> 
> --
> Cheers, Lorenzo
> 
