Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108911;
	b=YmyYkjnh6Kkp5i4sBv3VRdEccY+s23cPvvPZY++m5kAjJW6p6e+C1cufG1COyQtCCrA6
	 zQgTgEnHj6AL2/yunG4qOc6GnhWAVy0aUlycjdVxAZmtAOCN4x+kG+rgeBcwTJlXAHtny
	 GbyN/zfDzq9UCAzJHmz876OIgY8ZlyTAt68+n9W//vBcFeOOuPz6zDur4dktwysUSO/a0
	 2IuVIeImrj0M5O6jdZmWpmzvmt4Ij9ByKIrx4xLg+f1ZV00DKaYhsMGwSJTFoVfyBSpwK
	 p2MObqO6Y+Oc7Ay+Xz2ShcZkRfXAevmzuC/n4LHW8bILig02A7n7OBvx8V4BgNs5dBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108911;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nZwBzsCKRiV6aTSQgHvgLPXsZlR5e9A5xTIGp6KWF1g=;
	b=wIK6nlggmUO3VtzkMxZoyuenQO4RMho+/dGHn2uAHPMAEnpxxuGUX3ne6z7JO7U6QFrY
	 uj542j6AdRqvBOvDjywaFXughgiVs6HnobQqY2v/YRbxBK9hhhzthfkHxlcUw3qrM9KH2
	 wNWXMko6YThoBL2tRoy0Ae+QlrB3xNQRJn8jivxsF1Msj1t+63H+yKOCzCYArRt38tESB
	 W0RarXq2gjWes428GIL0F/llx9xMp93AYQrLB1Aqee2R5R23/XXzWCOlLGkjNGCBibnTd
	 Ayi1F2E916hsLZ5TA/Wx+gTFjQnDwUIHo9TD6ELwC+a+V9/Akj7yrVb9C58dmx12grQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2vGb9xb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C858E606A6B6;
	Tue,  1 Dec 2026 07:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2vGb9xb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FDE1F00A1A;
	Tue,  1 Dec 2026 07:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108911;
	bh=nZwBzsCKRiV6aTSQgHvgLPXsZlR5e9A5xTIGp6KWF1g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m2vGb9xbLLtbxuTQujLbjmr+eDjUXyJlcOs835ZiRud/klvwRzCro5T5AvkyinPQL
	 XqELpX9UdPTNg2JFEbkEjhQ7JXnndp+tIP+/Pt1WWNfru1gXAAdCi8m9s3LJWZvUk9
	 G+4kbqhs1kRSHjB1tWOnTkWsa8xcw67PFvC8+azE18yQUOmUMVrBkqkESbNxn4ZYOc
	 i8/A5vdChsKCjXs5PcLfYtbnOyhkQZYIL+ksFDuv5Bo3mI7ZoGPoyxiKJY+JPnnDJH
	 JY2Cn6WrD9yO+0+BxkeFcd/TeIJ41hWXzzWdaVUkr1NR15jFEwEMdDSY6vjTHGtFwy
	 xQDgh/VUWX+hA==
Date: Tue, 1 Dec 2026 09:08:27 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261201070827.GE31440@unreal>
References: <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
 <aw2LdA9hmx5lDvXc@gremlin>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw2LdA9hmx5lDvXc@gremlin>

On Mon, Nov 30, 2026 at 03:30:36PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 09:38:39AM -0500, Sasha Levin wrote:

<...>

> Anyway, to keep it short and sweet - change this patch into:
> 
> +The commit message **MUST** be to the point. "Patch formatting and changelogs"
> +in Documentation/process/5.Posting.rst asks for a changelog that conveys what
> +its readers need "in the most direct and concise way possible", and "Describe
> +your changes" in Documentation/process/submitting-patches.rst says what that
> +is. Keep the message as short as its content allows. Leave out markdown,
> +labels such as "Root cause:", a restatement of the subject, lists of what was
> +checked and the story of the investigation. Quote only the few lines of a log
> +that identify the problem, see "Backtraces in commit messages" in
> +Documentation/process/submitting-patches.rst.
> 
> Only and I'll happily give a tag. I suspect others here may feel the same
> way.

I would like to see the sentence “Quote only the few lines of a log ...” removed.
This is exactly why we are getting fake reports.

https://lore.kernel.org/workflows/20261126-backtrace-timestamps-v2-1-7bae8dce162c@nvidia.com/

The “Backtraces in commit messages” section of the documentation is also
incompatible with some of our debugging tools and aids.
https://lwn.net/Articles/1103714/

Thanks

> 
> --
> Cheers, Lorenzo
> 
