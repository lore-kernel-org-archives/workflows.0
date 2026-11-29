Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959363;
	b=UV067cbOQvQuAZHAtVDhG07UIAIY/MtkIaap0NiQRBhwCkIOunmySZdzB6vBN8gAzxgn
	 cDccF/aBhMSs+WuQNBggT6YrZVo+97mgX8KIFL24X3P3QG4+/XsQccUpWjP7O7mlhrwms
	 0y+9YgygYReMvXS0jryvQwn6xGRtn0RFv8qAWyHi0KYMR1B1alN6OJ6pdFWTAibAx41tt
	 qQKRztsZN+W7Sqrmos71pTMOpXxoMXsvzww09WR9UpmbvSc/Y6vLCvEMUSBwUC7mJVocR
	 02LX5tdHs3KeCN4eoYtnjmA0DA12jm/kCSeB/26NFcLr8Ke4vl83DdIoM4jkvjPIwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959363;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/LNYLx4Qg8pF7+Z1ud4XogUcE97ztGRAek1tPEFJe90=;
	b=1m75rfGIlmvlSvNgZn4+pB9E/kb5Z9ZcChFjxm9h2bLVlw8MoK9Od25Zwg9t5djyk/U+
	 omVaGKQh8ux8PmAX9XLQQx3f9dZiqozRrbN1PV+14probEU/6nRAb0Ja3ZUqwkQzaaJyW
	 OB5EF/9UNYkiBXQFOOOn7dQTdZK+llOd1Y57KWnx/0WSXQtBa6E8YNhC0UnGEfxtsdrDY
	 wjcWWJNzlVpD7svn7NQLVLmZ5Qpd30tfiSvTtA74jAxxLRIbZVrFShY6fmJ86FeBCxlgt
	 FJvPzc+5ojHLxPBZrnD25DW52LNHG/4u03h4ELScNHKQAdEdX/mY+Suw//z5tGfemiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kePwZz9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF84606A31C;
	Sun, 29 Nov 2026 13:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kePwZz9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178381F00896;
	Sun, 29 Nov 2026 13:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959363;
	bh=/LNYLx4Qg8pF7+Z1ud4XogUcE97ztGRAek1tPEFJe90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kePwZz9hhmBJyXXz2TD/SeCHW3vhK7sXduQNCAq5/OeIo/wlF+Z59dp+AZLnsQl+A
	 wNAIw4moV7uUIJyNq23a1vJJpI/d9mOQfdWfUP6J2pzhutl9iEDUsSPpdgqiK5fwPN
	 8PoYB+MVACDzk24uq7aRQIbn5tJzngqbekchBX+Jjbl8RxFEHNxE5Nh2iAq5SlmOQ8
	 N7KMxJP+LpQqNAlT25N1eKb+gV4gXQ1MbyuWYnne2P09uUUc0wDsyl3adp36GcDR2C
	 r79G2/8lr/s3DrE/WMIOmHP+32NhHs0fyUN8mK174UlovmAuME3koiUccOfO/Xlmfh
	 IQmT845w/nU3A==
Date: Sun, 29 Nov 2026 08:36:01 -0500
From: Sasha Levin <sashal@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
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
Message-ID: <awwqQQ61mfpfOlmv@laps>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local>
 <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
 <20261129131317.GI774860@unreal>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261129131317.GI774860@unreal>

On Sun, Nov 29, 2026 at 03:13:17PM +0200, Leon Romanovsky wrote:
>On Fri, Nov 27, 2026 at 09:18:34AM +0000, Lorenzo Stoakes (ARM) wrote:
>> +cc Laurent who is probably interested in this and AI policy stuff in general.
>
><...>
>
>> P.S. I see you have cc'd (what I assume are) a list of interested parties/those
>> who contributed AI-related documentation, as a member of both of those cohorts,
>> could I ask to be included going forwards please? :)
>
>Just subscribe to workflows@vger.kernel.org. It's all about AI these days.

I can ask helpdesk@ to create a ai@ mailing list if folks are interested.

-- 
Thanks,
Sasha
